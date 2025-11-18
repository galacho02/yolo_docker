FROM ubuntu:20.04
RUN apt-get update && apt-get install -y git wget build-essential
WORKDIR /app
RUN git clone https://github.com/pjreddie/darknet
WORKDIR /app/darknet
RUN make
RUN wget https://pjreddie.com/files/yolov3.weights
COPY ../run_yolo.sh .
RUN chmod +x run_yolo.sh
ENTRYPOINT ["./run_yolo.sh"]